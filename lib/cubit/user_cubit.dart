import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';

abstract class UserState {}

class UserInitialState extends UserState {}

class UserLoadingState extends UserState {}

class UserLoadedState extends UserState {
  final List<UserModel> users;
  final bool hasMore;
  final bool isLoadingMore;

  UserLoadedState({
    required this.users,
    bool? hasMore,
    bool? isLoadingMore,
  })  : hasMore = hasMore ?? true,
        isLoadingMore = isLoadingMore ?? false;

  UserLoadedState copyWith({
    List<UserModel>? users,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return UserLoadedState(
      users: users ?? this.users,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class UserErrorState extends UserState {
  final String message;
  UserErrorState(this.message);
}

class UserCubit extends Cubit<UserState> {
  final UserRepository userRepository;
  int _currentPage = 1;
  final int _pageLimit = 5;

  UserCubit({required this.userRepository}) : super(UserInitialState());

  Future<void> loadUsers() async {
    _currentPage = 1;
    emit(UserLoadingState());
    try {
      final newUsers = await userRepository.fetchUsers();
      emit(UserLoadedState(
        users: newUsers,
        hasMore: newUsers.length >= _pageLimit,
        isLoadingMore: false,
      ));
    } catch (e) {
      emit(UserErrorState(e.toString()));
    }
  }

  Future<void> loadMoreUsers() async {
    if (state is! UserLoadedState) return;

    final currentState = state as UserLoadedState;
    final bool currentlyLoading = currentState.isLoadingMore;
    final bool canLoadMore = currentState.hasMore;

    if (currentlyLoading || !canLoadMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    try {
      _currentPage++;
      final newUsers = await userRepository.fetchUsers();

      final updatedList = List<UserModel>.from(currentState.users)..addAll(newUsers);

      emit(currentState.copyWith(
        users: updatedList,
        hasMore: newUsers.length >= _pageLimit,
        isLoadingMore: false,
      ));
    } catch (_) {
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }
}

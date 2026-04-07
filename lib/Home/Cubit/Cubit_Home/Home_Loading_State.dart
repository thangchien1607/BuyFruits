class HomeLoadingState {
  final String message;
  final bool isLoading;

  HomeLoadingState({
    this.message = '',
    this.isLoading = false,
  });
  HomeLoadingState copyWith({
    String? message,
    bool? isLoading,
  }) {
    return HomeLoadingState(
      message: message ?? this.message,
      isLoading: isLoading ?? this.isLoading,
    );
}}
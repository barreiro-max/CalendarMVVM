extension CalendarViewModel {
    static var preview: CalendarViewModel {
        CalendarViewModel(dayService: DayService.mock)
    }
}

module tools
    use types, only: ikind, rkind
    use records, only: somestr
    implicit none
    private
    public :: printrecords, totalval
contains

    subroutine printrecords(items)
        implicit none
        type(somestr), dimension(:), intent(in) :: items
        integer(kind=ikind) :: i
        do i=1, ubound(items, 1)
            print *, items(i)%id, items(i)%value
        end do
    end subroutine printrecords

    function totalval(items) result(total)
        implicit none
        type(somestr), dimension(:), intent(in) :: items
        real(kind=rkind) :: total
        integer(kind=ikind) :: i
        total = 0.0_rkind
        do i=1, ubound(items, 1)
            total = total + items(i)%value
        end do
    end function totalval

end module tools

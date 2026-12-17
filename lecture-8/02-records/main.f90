program main
    use types, only: ikind, rkind
    use records, only: somestr
    use tools, only: printrecords, totalval
    implicit none

    type(somestr), dimension(:), allocatable :: items
    integer(kind=ikind) :: i
    allocate(items(3))
    do i=1, ubound(items, 1)
        items(i)%id = i
        items(i)%value = real(i, kind=rkind) * 10.0_rkind
    end do

    call printrecords(items)
    print *, "Total:", totalval(items)
    deallocate(items)
end program main

import DkLaw.Basic

namespace DkLaw.D.B20200963405
open DkLaw

def law : Law :=
  ⟨"B20200963405", "/eli/retsinfo/2020/9634", "BEKH",
   "BL 3-8 A Bestemmelser om ændring af BL 3-8, Bestemmelser om etablering, drift og tekniske krav til helikopterflyvepladser, 3. udgave af 13. maj 2020 Udgave 1, 15. september 2020", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200963405

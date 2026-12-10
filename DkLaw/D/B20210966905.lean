import DkLaw.Basic

namespace DkLaw.D.B20210966905
open DkLaw

def law : Law :=
  ⟨"B20210966905", "/eli/retsinfo/2021/9669", "BEKH",
   "BL 7-4 Bestemmelser om ophævelse af bestemmelser om flyveredningstjeneste og flyveredningscentraler (3. udgave af 7. september 2021)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210966905

import DkLaw.Basic

namespace DkLaw.D.B19961793005
open DkLaw

def law : Law :=
  ⟨"B19961793005", "/eli/retsinfo/1996/17930", "BEKH",
   "Bestemmelser om nationalt VHF-telefonistcertifikat, dansk eller engelsk fraseologi", "BL 6-63",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19961793005

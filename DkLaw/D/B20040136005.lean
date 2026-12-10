import DkLaw.Basic

namespace DkLaw.D.B20040136005
open DkLaw

def law : Law :=
  ⟨"B20040136005", "/eli/lta/2004/1360", "BEKH",
   "Bekendtgørelse for Grønland om afgifter m.v. til dækning af Ædelmetalkontrollens udgifter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040136005

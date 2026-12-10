import DkLaw.Basic

namespace DkLaw.D.B19480008405
open DkLaw

def law : Law :=
  ⟨"B19480008405", "/eli/lta/1948/84", "BEKH",
   "Bekendtgørelse om tilbagelevering og registrering af våben m.v. hidrørende fra modstandsbevægelsen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19480008405

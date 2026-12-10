import DkLaw.Basic

namespace DkLaw.D.B20060146905
open DkLaw

def law : Law :=
  ⟨"B20060146905", "/eli/lta/2006/1469", "BEKH",
   "Bekendtgørelse for Grønland om registrering af aktiver i direkte tegnende forsikringsselskaber, tværgående pensionskasser og filialer i Grønland af udenlandske direkte tegnende forsikringsselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060146905

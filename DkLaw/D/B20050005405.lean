import DkLaw.Basic

namespace DkLaw.D.B20050005405
open DkLaw

def law : Law :=
  ⟨"B20050005405", "/eli/lta/2005/54", "BEKH",
   "Bekendtgørelse for Grønland om overdragelse af grønlandske forsikringsselskabers forsikringsbestande tegnet ved filial eller ved udøvelse af virksomhed i form af grænseoverskridende tjenesteydelser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050005405

import DkLaw.Basic

namespace DkLaw.D.B19810034805
open DkLaw

def law : Law :=
  ⟨"B19810034805", "/eli/lta/1981/348", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende uddannelsen af kliniske diætassistenter fra indenrigsministeriet til undervisningsministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19810034805

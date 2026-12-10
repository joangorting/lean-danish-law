import DkLaw.Basic

namespace DkLaw.D.B20140121105
open DkLaw

def law : Law :=
  ⟨"B20140121105", "/eli/lta/2014/1211", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om henlæggelse af visse beføjelser på boligområdet til Erhvervs- og Byggestyrelsen samt om afskæring af klageadgang", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140121105

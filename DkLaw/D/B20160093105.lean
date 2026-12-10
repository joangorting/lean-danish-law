import DkLaw.Basic

namespace DkLaw.D.B20160093105
open DkLaw

def law : Law :=
  ⟨"B20160093105", "/eli/lta/2016/931", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om henlæggelse af visse opgaver og beføjelser til Skov- og Naturstyrelsen og Direktoratet for FødevareErhverv", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160093105

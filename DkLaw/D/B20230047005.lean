import DkLaw.Basic

namespace DkLaw.D.B20230047005
open DkLaw

def law : Law :=
  ⟨"B20230047005", "/eli/lta/2023/470", "BEKH",
   "Bekendtgørelse om henlæggelse af visse opgaver og beføjelser til Plan- og Landdistriktsstyrelsen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11", "13", 0⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 12", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230047005

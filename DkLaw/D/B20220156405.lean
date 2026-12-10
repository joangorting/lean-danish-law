import DkLaw.Basic

namespace DkLaw.D.B20220156405
open DkLaw

def law : Law :=
  ⟨"B20220156405", "/eli/lta/2022/1564", "BEKH",
   "Bekendtgørelse for Grønland om politiets anvendelse af visse magtmidler m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 4, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "25 a" ⟨"active", 1, []⟩ (.node .leaf "25 b" ⟨"active", 1, []⟩ .leaf)) "25 c" ⟨"active", 2, []⟩ (.node (.node .leaf "25 d" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf))) "28" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 3", "15", 0⟩, ⟨"§ 3", "21", 0⟩, ⟨"§ 3", "25 a", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 19", "15", 0⟩, ⟨"§ 26", "4", 0⟩, ⟨"§ 26", "10", 0⟩, ⟨"§ 26", "15", 0⟩, ⟨"§ 26", "21", 0⟩, ⟨"§ 26", "25 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220156405

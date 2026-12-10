import DkLaw.Basic

namespace DkLaw.D.B20240051305
open DkLaw

def law : Law :=
  ⟨"B20240051305", "/eli/lta/2024/513", "BEKH",
   "Bekendtgørelse om universiteternes internationale uddannelsesforløb", "International uddannelsesbekendtgørelse",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 6, []⟩ .leaf)) "26" ⟨"active", 4, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 4⟩, ⟨"§ 2, stk. 4", "10", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 2", "9", 2⟩, ⟨"§ 3, stk. 2", "17", 0⟩, ⟨"§ 3, stk. 2", "27", 0⟩, ⟨"§ 3, stk. 3", "15", 2⟩, ⟨"§ 3, stk. 4", "9", 2⟩, ⟨"§ 3, stk. 4", "17", 0⟩, ⟨"§ 5", "10", 0⟩, ⟨"§ 9, stk. 1", "16", 0⟩, ⟨"§ 12, stk. 2", "19", 0⟩, ⟨"§ 14, stk. 2", "8", 0⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 17", "18", 2⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 3", "16", 3⟩, ⟨"§ 23, stk. 3", "9", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240051305

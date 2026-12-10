import DkLaw.Basic

namespace DkLaw.D.A20170103829
open DkLaw

def law : Law :=
  ⟨"A20170103829", "/eli/lta/2017/1038", "LBKH",
   "Bekendtgørelse af lov om videregående uddannelse (videreuddannelsessystemet) for voksne", "VFV-loven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 7, []⟩ (.node .leaf "15 a" ⟨"active", 6, []⟩ .leaf))) "15 b" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "15 h" ⟨"active", 3, []⟩ .leaf) "15 i" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 6, []⟩ .leaf)) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)))) "20 a" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"repealed", 0, []⟩ (.node .leaf "24" ⟨"repealed", 0, []⟩ .leaf)) "25" ⟨"active", 4, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf))) "29" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "30 a" ⟨"active", 5, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf)) "32 a" ⟨"active", 3, []⟩ (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 7", "15", 3⟩, ⟨"§ 15 a, stk. 2", "15 b", 3⟩, ⟨"§ 15 a, stk. 3", "15", 0⟩, ⟨"§ 15 a, stk. 3", "20", 0⟩, ⟨"§ 15 a, stk. 3", "21", 0⟩, ⟨"§ 20", "15 a", 0⟩, ⟨"§ 20 a, stk. 1", "20 a", 2⟩, ⟨"§ 20 a, stk. 1", "20 a", 3⟩, ⟨"§ 25, stk. 4", "15 a", 0⟩, ⟨"§ 30 a, stk. 1", "15 a", 1⟩, ⟨"§ 32 a, stk. 2", "32 a", 1⟩, ⟨"§ 32 a, stk. 3", "32 a", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170103829

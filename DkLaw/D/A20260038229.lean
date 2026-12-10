import DkLaw.Basic

namespace DkLaw.D.A20260038229
open DkLaw

def law : Law :=
  ⟨"A20260038229", "/eli/lta/2026/382", "LBKH",
   "Bekendtgørelse af lov om forberedende voksenundervisning og ordblindeundervisning for voksne og Ordblindetesten", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"repealed", 0, []⟩ .leaf)) "12" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"repealed", 0, []⟩ .leaf))) "17" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 8, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf) "19 a" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)) "2 a" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "2 b" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "24 a" ⟨"active", 2, []⟩ .leaf) "24 b" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "4" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "4 a" ⟨"active", 4, []⟩ .leaf) "4 b" ⟨"active", 3, []⟩ .leaf) "4 c" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "5 a" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2 b", 0⟩, ⟨"§ 2, stk. 2", "2 b", 0⟩, ⟨"§ 2 a, stk. 1", "2 b", 0⟩, ⟨"§ 2 a, stk. 2", "2 b", 0⟩, ⟨"§ 2 b, stk. 1", "2", 0⟩, ⟨"§ 2 b, stk. 1", "2 a", 0⟩, ⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 4 b, stk. 2", "4 b", 1⟩, ⟨"§ 4 c, stk. 1", "4 b", 1⟩, ⟨"§ 4 c, stk. 2", "4 b", 1⟩, ⟨"§ 4 c, stk. 3", "4 c", 1⟩, ⟨"§ 4 c, stk. 3", "4 c", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "2 a", 0⟩, ⟨"§ 5, stk. 1", "4 a", 4⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "13", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 24 a, stk. 2", "24 a", 1⟩, ⟨"§ 24 b, stk. 1", "7", 0⟩, ⟨"§ 24 b, stk. 1", "2 b", 0⟩, ⟨"§ 24 b, stk. 2", "24 b", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260038229

import DkLaw.Basic

namespace DkLaw.D.A20190083629
open DkLaw

def law : Law :=
  ⟨"A20190083629", "/eli/lta/2019/836", "LBKH",
   "Bekendtgørelse af lov om Center for Cybersikkerhed", "CFCS-loven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 7, []⟩ .leaf))) "17 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "24 a" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 5, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "6 a" ⟨"active", 2, []⟩ .leaf) "6 b" ⟨"active", 2, []⟩ (.node .leaf "6 c" ⟨"active", 2, []⟩ .leaf))) "7" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "7 a" ⟨"active", 2, []⟩ .leaf) "7 b" ⟨"active", 3, []⟩ .leaf) "7 c" ⟨"active", 1, []⟩ (.node .leaf "7 d" ⟨"active", 1, []⟩ .leaf)) "8" ⟨"active", 3, []⟩ (.node (.node .leaf "8 a" ⟨"active", 2, []⟩ .leaf) "8 b" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "3", 3⟩, ⟨"§ 4", "3", 4⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "3", 3⟩, ⟨"§ 6 c, stk. 2", "6 c", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7 a, stk. 1", "7", 0⟩, ⟨"§ 7 b, stk. 1", "7", 0⟩, ⟨"§ 7 b, stk. 2", "7", 0⟩, ⟨"§ 7 b, stk. 3", "7 b", 2⟩, ⟨"§ 8, stk. 1", "13", 0⟩, ⟨"§ 8, stk. 2", "3", 3⟩, ⟨"§ 8, stk. 2", "3", 4⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 15", "6 a", 0⟩, ⟨"§ 16, stk. 3", "6 b", 0⟩, ⟨"§ 16, stk. 3", "6 c", 0⟩, ⟨"§ 16, stk. 6", "6 a", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 5", "16", 0⟩, ⟨"§ 17, stk. 6", "6 a", 0⟩, ⟨"§ 17 a", "17", 0⟩, ⟨"§ 17 a", "6 b", 0⟩, ⟨"§ 17 a", "6 c", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 23, stk. 1", "13", 0⟩, ⟨"§ 24 a, stk. 1", "7 b", 2⟩, ⟨"§ 24 a, stk. 2", "3", 5⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 25, stk. 4", "25", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190083629

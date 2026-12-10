import DkLaw.Basic

namespace DkLaw.D.A20200079830
open DkLaw

def law : Law :=
  ⟨"A20200079830", "/eli/lta/2020/798", "LOVH",
   "Lov om ædle metaller og konfliktmineraler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 12, stk. 4", "6", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 13, stk. 2", "14", 1⟩, ⟨"§ 13, stk. 2", "15", 1⟩, ⟨"§ 13, stk. 2", "15", 2⟩, ⟨"§ 13, stk. 2", "16", 1⟩, ⟨"§ 13, stk. 2", "16", 2⟩, ⟨"§ 13, stk. 2", "16", 3⟩, ⟨"§ 13, stk. 2", "6", 5⟩, ⟨"§ 13, stk. 2", "8", 3⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 2", "16", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 21, stk. 1", "3", 2⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 21, stk. 1", "4", 3⟩, ⟨"§ 21, stk. 1", "5", 1⟩, ⟨"§ 21, stk. 1", "5", 2⟩, ⟨"§ 21, stk. 1", "5", 3⟩, ⟨"§ 21, stk. 1", "6", 2⟩, ⟨"§ 21, stk. 1", "6", 1⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 1", "6", 4⟩, ⟨"§ 21, stk. 1", "12", 3⟩, ⟨"§ 21, stk. 2", "6", 5⟩, ⟨"§ 21, stk. 2", "12", 4⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 22, stk. 2", "11", 0⟩, ⟨"§ 22, stk. 2", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200079830

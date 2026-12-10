import DkLaw.Basic

namespace DkLaw.D.A20170153230
open DkLaw

def law : Law :=
  ⟨"A20170153230", "/eli/lta/2017/1532", "LOVH",
   "Lov om udlodning af overskud og udbytte fra lotteri", "Udlodningsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "20" ⟨"active", 3, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 4, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 8, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 4⟩, ⟨"§ 2, stk. 1", "2", 5⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 4⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 3", "17", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "5", 5⟩, ⟨"§ 5, stk. 7", "4", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 5⟩, ⟨"§ 7, stk. 7", "7", 5⟩, ⟨"§ 7, stk. 8", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 2", "18", 0⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 1", "18", 0⟩, ⟨"§ 24", "18", 0⟩, ⟨"§ 25", "4", 0⟩, ⟨"§ 25", "17", 0⟩, ⟨"§ 26, stk. 1", "4", 0⟩, ⟨"§ 26, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 1", "4", 1⟩, ⟨"§ 27, stk. 1", "7", 0⟩, ⟨"§ 27, stk. 1", "8", 0⟩, ⟨"§ 27, stk. 1", "15", 0⟩, ⟨"§ 27, stk. 1", "16", 0⟩, ⟨"§ 27, stk. 1", "19", 0⟩, ⟨"§ 27, stk. 1", "21", 0⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 2", "6", 0⟩, ⟨"§ 27, stk. 2", "20", 0⟩, ⟨"§ 28, stk. 1", "2", 1⟩, ⟨"§ 29", "2", 0⟩, ⟨"§ 29", "4", 0⟩, ⟨"§ 29", "24", 0⟩, ⟨"§ 30", "4", 0⟩, ⟨"§ 30", "24", 0⟩, ⟨"§ 31, stk. 2", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170153230

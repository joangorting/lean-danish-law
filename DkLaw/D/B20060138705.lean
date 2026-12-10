import DkLaw.Basic

namespace DkLaw.D.B20060138705
open DkLaw

def law : Law :=
  ⟨"B20060138705", "/eli/lta/2006/1387", "BEKH",
   "Bekendtgørelse om betaling for botilbud m.v. efter servicelovens kapitel 20 samt om flytteret i forbindelse med botilbud efter § 108", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 11, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "109", 0⟩, ⟨"§ 2, stk. 2", "110", 0⟩, ⟨"§ 4", "108", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "10", 0⟩, ⟨"§ 4", "17", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "6", 3⟩, ⟨"§ 5, stk. 1", "6", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 7, stk. 4", "7", 8⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 6", "7", 3⟩, ⟨"§ 7, stk. 7", "7", 3⟩, ⟨"§ 7, stk. 7", "7", 4⟩, ⟨"§ 7, stk. 7", "7", 5⟩, ⟨"§ 7, stk. 7", "7", 6⟩, ⟨"§ 7, stk. 9", "7", 3⟩, ⟨"§ 7, stk. 9", "7", 4⟩, ⟨"§ 7, stk. 9", "7", 5⟩, ⟨"§ 7, stk. 9", "7", 6⟩, ⟨"§ 7, stk. 9", "7", 7⟩, ⟨"§ 7, stk. 9", "7", 8⟩, ⟨"§ 7, stk. 10", "7", 3⟩, ⟨"§ 7, stk. 10", "7", 4⟩, ⟨"§ 7, stk. 10", "7", 5⟩, ⟨"§ 7, stk. 10", "7", 6⟩, ⟨"§ 7, stk. 10", "7", 7⟩, ⟨"§ 7, stk. 10", "7", 8⟩, ⟨"§ 7, stk. 10", "7", 9⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 5⟩, ⟨"§ 13, stk. 5", "13", 4⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 13, stk. 6", "13", 4⟩, ⟨"§ 13, stk. 6", "13", 3⟩, ⟨"§ 13, stk. 7", "13", 4⟩, ⟨"§ 13, stk. 8", "13", 1⟩, ⟨"§ 13, stk. 8", "13", 4⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 1", "15", 3⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 3", "11", 0⟩, ⟨"§ 16, stk. 3", "13", 0⟩, ⟨"§ 17, stk. 1", "7", 1⟩, ⟨"§ 17, stk. 1", "7", 7⟩, ⟨"§ 17, stk. 1", "7", 10⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 1", "17", 3⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 18, stk. 2", "92", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 109", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 110", "missing_para"⟩, ⟨"§ 4", "§ 108", "missing_para"⟩, ⟨"§ 18, stk. 2", "§ 92", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060138705

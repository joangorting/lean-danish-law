import DkLaw.Basic

namespace DkLaw.D.B20200158705
open DkLaw

def law : Law :=
  ⟨"B20200158705", "/eli/lta/2020/1587", "BEKH",
   "Bekendtgørelse om beskikkelse af bygningssagkyndige og udarbejdelse af tilstandsrapporter som led i huseftersynsordningen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "8", 4⟩, ⟨"§ 5, stk. 3", "8", 5⟩, ⟨"§ 5, stk. 3", "8", 6⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 3", "4", 1⟩, ⟨"§ 8, stk. 5", "4", 3⟩, ⟨"§ 9, stk. 1", "5", 4⟩, ⟨"§ 11", "4", 1⟩, ⟨"§ 11", "23", 0⟩, ⟨"§ 12", "4", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 19", "11", 0⟩, ⟨"§ 21", "11", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200158705

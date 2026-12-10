import DkLaw.Basic

namespace DkLaw.D.B20110002005
open DkLaw

def law : Law :=
  ⟨"B20110002005", "/eli/lta/2011/20", "BEKH",
   "Bekendtgørelse om disciplinær- og klagenævnet for beskikkede bygningssagkyndige", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 2", "10", 4⟩, ⟨"§ 3, stk. 2", "15", 5⟩, ⟨"§ 3, stk. 3", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 12, stk. 3", "7", 1⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 15, stk. 1", "10", 3⟩, ⟨"§ 15, stk. 1", "10", 4⟩, ⟨"§ 15, stk. 4", "1", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110002005

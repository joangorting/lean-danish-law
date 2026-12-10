import DkLaw.Basic

namespace DkLaw.D.B20220076805
open DkLaw

def law : Law :=
  ⟨"B20220076805", "/eli/lta/2022/768", "BEKH",
   "Bekendtgørelse om værdiansættelse af pant og lån i skibe som stilles til sikkerhed for udstedelse af særligt dækkede obligationer og skibskreditobligationer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 8, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 2", "3", 6⟩, ⟨"§ 2, stk. 2", "3", 7⟩, ⟨"§ 3, stk. 6", "47", 1⟩, ⟨"§ 3, stk. 7", "1", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 10", "3", 0⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 11, stk. 2", "3", 1⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 16, stk. 1", "1", 2⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 16, stk. 1", "4", 1⟩, ⟨"§ 16, stk. 1", "4", 2⟩, ⟨"§ 16, stk. 1", "4", 3⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "11", 1⟩, ⟨"§ 16, stk. 1", "11", 2⟩, ⟨"§ 16, stk. 1", "11", 5⟩, ⟨"§ 16, stk. 1", "11", 6⟩, ⟨"§ 16, stk. 1", "11", 7⟩, ⟨"§ 16, stk. 1", "11", 8⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 6", "§ 47", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220076805

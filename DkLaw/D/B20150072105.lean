import DkLaw.Basic

namespace DkLaw.D.B20150072105
open DkLaw

def law : Law :=
  ⟨"B20150072105", "/eli/lta/2015/721", "BEKH",
   "Bekendtgørelse om opfyldelse af boligkravet i familiesammenføringssager og om kommunalbestyrelsens udtalelse om referencens boligforhold", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 3", "5", 0⟩, ⟨"§ 2, stk. 3", "6", 0⟩, ⟨"§ 2, stk. 4", "4", 0⟩, ⟨"§ 2, stk. 4", "5", 0⟩, ⟨"§ 2, stk. 4", "6", 0⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 5", "4", 0⟩, ⟨"§ 2, stk. 5", "5", 0⟩, ⟨"§ 2, stk. 5", "6", 0⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "4", 0⟩, ⟨"§ 2, stk. 6", "5", 0⟩, ⟨"§ 2, stk. 6", "6", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 3, stk. 1", "2", 5⟩, ⟨"§ 3, stk. 1", "2", 6⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 2", "2", 4⟩, ⟨"§ 3, stk. 2", "2", 5⟩, ⟨"§ 3, stk. 2", "2", 6⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 4, stk. 1", "1", 5⟩, ⟨"§ 4, stk. 2", "1", 5⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "4", 0⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 2", "11", 2⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 1", "11", 2⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "8", 2⟩, ⟨"§ 9, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 1", "2", 2⟩, ⟨"§ 10, stk. 2", "2", 5⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 3", "8", 2⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 3", "8", 1⟩, ⟨"§ 11, stk. 4", "4", 0⟩, ⟨"§ 11, stk. 4", "8", 1⟩, ⟨"§ 11, stk. 5", "8", 2⟩, ⟨"§ 12", "8", 1⟩, ⟨"§ 12", "8", 2⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "9", 3⟩, ⟨"§ 13", "8", 1⟩, ⟨"§ 13", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150072105

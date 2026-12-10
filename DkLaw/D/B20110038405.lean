import DkLaw.Basic

namespace DkLaw.D.B20110038405
open DkLaw

def law : Law :=
  ⟨"B20110038405", "/eli/lta/2011/384", "BEKH",
   "Bekendtgørelse om koordineret anvendelse af netelementer i elektroniske kommunikationsnet og tilhørende faciliteter samt ledningsnet i bygninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 1⟩, ⟨"§ 4, stk. 2", "5", 3⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "5", 1⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "5", 1⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15", "5", 1⟩, ⟨"§ 15", "8", 1⟩, ⟨"§ 15", "4", 1⟩, ⟨"§ 15", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110038405

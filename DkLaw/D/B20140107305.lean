import DkLaw.Basic

namespace DkLaw.D.B20140107305
open DkLaw

def law : Law :=
  ⟨"B20140107305", "/eli/lta/2014/1073", "BEKH",
   "Bekendtgørelse om supercykelstier under »Pulje til supercykelstier og cykelparkering«", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "7", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 6", "10", 0⟩, ⟨"§ 9, stk. 6", "9", 7⟩, ⟨"§ 9, stk. 7", "9", 5⟩, ⟨"§ 9, stk. 7", "9", 6⟩, ⟨"§ 10", "9", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140107305

import DkLaw.Basic

namespace DkLaw.D.B20130105605
open DkLaw

def law : Law :=
  ⟨"B20130105605", "/eli/lta/2013/1056", "BEKH",
   "Bekendtgørelse om videreuddannelsen i odontologisk praksis", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 6, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "5", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 5", "8", 2⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 2", "5", 2⟩, ⟨"§ 8, stk. 2", "5", 3⟩, ⟨"§ 8, stk. 2", "5", 4⟩, ⟨"§ 8, stk. 2", "9", 3⟩, ⟨"§ 8, stk. 2", "10", 2⟩, ⟨"§ 10, stk. 2", "8", 2⟩, ⟨"§ 12", "2", 5⟩, ⟨"§ 13, stk. 2", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130105605

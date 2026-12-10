import DkLaw.Basic

namespace DkLaw.D.B20190029205
open DkLaw

def law : Law :=
  ⟨"B20190029205", "/eli/lta/2019/292", "BEKH",
   "Bekendtgørelse om retsgenetiske undersøgelser i sager om faderskab og medmoderskab", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "1", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 5, stk. 2", "4", 3⟩, ⟨"§ 5, stk. 2", "4", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190029205

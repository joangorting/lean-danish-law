import DkLaw.Basic

namespace DkLaw.D.B20250096405
open DkLaw

def law : Law :=
  ⟨"B20250096405", "/eli/lta/2025/964", "BEKH",
   "Bekendtgørelse om refusion af offentlige sundhedsudgifter og udgifter til visse sociale ydelser i henhold til overenskomster med andre stater eller til EU-retten", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 1", "5", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250096405

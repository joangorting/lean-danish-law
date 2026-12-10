import DkLaw.Basic

namespace DkLaw.D.B20150140605
open DkLaw

def law : Law :=
  ⟨"B20150140605", "/eli/lta/2015/1406", "BEKH",
   "Bekendtgørelse om særlige regler for fiskeri og fredning af ørred for Bornholm og Christiansø (Ertholmene)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "7", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 6, stk. 1", "8", 2⟩, ⟨"§ 6, stk. 1", "7", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "7", 3⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 1", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150140605

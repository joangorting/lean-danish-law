import DkLaw.Basic

namespace DkLaw.D.B20120141205
open DkLaw

def law : Law :=
  ⟨"B20120141205", "/eli/lta/2012/1412", "BEKH",
   "Bekendtgørelse om måling af røggasmængde og opgørelse af indfyret energi i affaldsforbrændingsanlæg med henblik på betaling af energiafgift og CO2-afgift", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 1", "20", 3⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "20", 4⟩, ⟨"§ 7, stk. 2", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 1", "§ 20", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 20", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120141205

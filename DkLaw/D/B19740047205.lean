import DkLaw.Basic

namespace DkLaw.D.B19740047205
open DkLaw

def law : Law :=
  ⟨"B19740047205", "/eli/lta/1974/472", "BEKH",
   "Bekendtgørelse om ophævelse af bestemmelser i bekendtgørelser, udstedt i henhold til lov om levnedsmidler m.m. og lov om dybfrosne levnedsmidler m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "5", 2⟩, ⟨"§ 1", "16", 0⟩, ⟨"§ 2, stk. 1", "16", 0⟩, ⟨"§ 2, stk. 1", "17", 0⟩, ⟨"§ 2, stk. 1", "18", 0⟩, ⟨"§ 2, stk. 1", "19", 0⟩, ⟨"§ 2, stk. 1", "22", 1⟩, ⟨"§ 2, stk. 2", "15", 0⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 3", "1", 3⟩, ⟨"§ 3", "7", 0⟩, ⟨"§ 3", "8", 1⟩, ⟨"§ 3", "20", 2⟩, ⟨"§ 3", "22", 1⟩, ⟨"§ 3", "23", 2⟩, ⟨"§ 3", "3", 2⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "8", 1⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 5, stk. 2", "stk_out_of_range"⟩, ⟨"§ 1", "§ 16", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 16", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 17", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 18", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 19", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 22", "missing_para"⟩, ⟨"§ 2, stk. 2", "§ 15", "missing_para"⟩, ⟨"§ 3", "§ 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3", "§ 1, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3", "§ 7", "missing_para"⟩, ⟨"§ 3", "§ 8", "missing_para"⟩, ⟨"§ 3", "§ 20", "missing_para"⟩, ⟨"§ 3", "§ 22", "missing_para"⟩, ⟨"§ 3", "§ 23", "missing_para"⟩, ⟨"§ 3", "§ 3, stk. 2", "stk_out_of_range"⟩, ⟨"§ 4", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19740047205

import DkLaw.Basic

namespace DkLaw.D.B20210021705
open DkLaw

def law : Law :=
  ⟨"B20210021705", "/eli/lta/2021/217", "BEKH",
   "Bekendtgørelse om udmøntning af kompensation for tabt deltagerbetaling til aftenskoler, Folkeuniversitetet og daghøjskoler som følge af Covid-19", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 2", "6", 2⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 1", "7", 3⟩, ⟨"§ 8, stk. 2", "7", 3⟩, ⟨"§ 8, stk. 3", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210021705

import DkLaw.Basic

namespace DkLaw.D.B20230038805
open DkLaw

def law : Law :=
  ⟨"B20230038805", "/eli/lta/2023/388", "BEKH",
   "Bekendtgørelse om udmøntning af kompensation for tabt deltagerbetaling til folkehøjskoler, den folkeoplysende voksenundervisning, daghøjskoler og Folkeuniversitetet som følge af Covid-19", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230038805

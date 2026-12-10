import DkLaw.Basic

namespace DkLaw.D.B20210061205
open DkLaw

def law : Law :=
  ⟨"B20210061205", "/eli/lta/2021/612", "BEKH",
   "Bekendtgørelse om midlertidig kompensationsordning for produktionsomkostninger til kulturinstitutioner m.v. der modtager driftstilskud m.v. fra Kulturministeriet eller visse driftslignende tilskud fra", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "4", 3⟩, ⟨"§ 1, stk. 2", "4", 4⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "7", 2⟩, ⟨"§ 1, stk. 2", "1", 2⟩, ⟨"§ 1, stk. 3", "4", 5⟩, ⟨"§ 1, stk. 3", "4", 6⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 6", "20", 0⟩, ⟨"§ 1, stk. 7", "21", 0⟩, ⟨"§ 2", "1", 6⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 5", "1", 1⟩, ⟨"§ 4, stk. 5", "1", 2⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 3⟩, ⟨"§ 6, stk. 2", "5", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 11, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 6", "§ 20", "missing_para"⟩, ⟨"§ 1, stk. 7", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210061205

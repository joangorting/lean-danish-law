import DkLaw.Basic

namespace DkLaw.D.B20140123605
open DkLaw

def law : Law :=
  ⟨"B20140123605", "/eli/lta/2014/1236", "BEKH",
   "Bekendtgørelse om klageadgang og tilsyn med handicappedes og bevægelseshæmmedes adgang til havneterminaler m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 6", "2", 4⟩, ⟨"§ 6", "3", 4⟩, ⟨"§ 6", "5", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140123605

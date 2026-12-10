import DkLaw.Basic

namespace DkLaw.D.B20190123505
open DkLaw

def law : Law :=
  ⟨"B20190123505", "/eli/lta/2019/1235", "BEKH",
   "Bekendtgørelse om optælling og registrering af de ombordværende på passagerskibe, som sejler til og fra havne i Fællesskabets medlemsstater", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 6, stk. 2", "3", 3⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 3⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190123505

import DkLaw.Basic

namespace DkLaw.D.B20150077805
open DkLaw

def law : Law :=
  ⟨"B20150077805", "/eli/lta/2015/778", "BEKH",
   "Bekendtgørelse om niveauoverkørsler, der ikke er åbne for almindelig færdsel", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "63", 1⟩, ⟨"§ 3, stk. 1", "48", 2⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "3", 3⟩, ⟨"§ 5", "3", 4⟩, ⟨"§ 5", "3", 5⟩, ⟨"§ 5", "3", 6⟩, ⟨"§ 5", "3", 7⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 63", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 48", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150077805

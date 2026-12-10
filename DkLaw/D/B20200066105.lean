import DkLaw.Basic

namespace DkLaw.D.B20200066105
open DkLaw

def law : Law :=
  ⟨"B20200066105", "/eli/lta/2020/661", "BEKH",
   "Bekendtgørelse om optagelse på valglisten til Europa-Parlamentsvalg af personer med dansk indfødsret, der har fast bopæl i en af de øvrige medlemsstater i Den Europæiske Union", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "10", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 2", "11", 1⟩, ⟨"§ 8, stk. 3", "11", 2⟩, ⟨"§ 8, stk. 3", "11", 3⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 11, stk. 5", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200066105

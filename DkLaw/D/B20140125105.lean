import DkLaw.Basic

namespace DkLaw.D.B20140125105
open DkLaw

def law : Law :=
  ⟨"B20140125105", "/eli/lta/2014/1251", "BEKH",
   "Bekendtgørelse om overenskomst mellem en kommunalbestyrelse og en institution, der udbyder erhvervsuddannelse, om varetagelse af 10. klasseundervisning samt om 10.-klasseforløbene eud10 og kombineret ", "10. klassebekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "19 e", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 8, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 19 e", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140125105

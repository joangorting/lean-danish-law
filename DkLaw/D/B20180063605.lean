import DkLaw.Basic

namespace DkLaw.D.B20180063605
open DkLaw

def law : Law :=
  ⟨"B20180063605", "/eli/lta/2018/636", "BEKH",
   "Bekendtgørelse om dækningsområdet for lov om klage- og erstatningsadgang inden for sundhedsvæsenet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 11, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 6⟩, ⟨"§ 5, stk. 1", "5", 7⟩, ⟨"§ 5, stk. 1", "5", 8⟩, ⟨"§ 5, stk. 1", "5", 9⟩, ⟨"§ 5, stk. 1", "5", 10⟩, ⟨"§ 5, stk. 1", "5", 11⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180063605

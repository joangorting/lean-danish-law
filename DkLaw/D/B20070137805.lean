import DkLaw.Basic

namespace DkLaw.D.B20070137805
open DkLaw

def law : Law :=
  ⟨"B20070137805", "/eli/lta/2007/1378", "BEKH",
   "Bekendtgørelse for Færøerne om undtagelser fra kongelig anordning om ikrafttræden for Færøerne af årsregnskabsloven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "37", 1⟩, ⟨"§ 4, stk. 3", "38", 2⟩, ⟨"§ 6", "5", 3⟩, ⟨"§ 8, stk. 2", "101", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 37", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 38", "missing_para"⟩, ⟨"§ 8, stk. 2", "§ 101", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070137805

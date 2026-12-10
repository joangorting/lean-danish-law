import DkLaw.Basic

namespace DkLaw.D.B20080080205
open DkLaw

def law : Law :=
  ⟨"B20080080205", "/eli/lta/2008/802", "BEKH",
   "Bekendtgørelse for Grønland om disciplinærnævn for statsautoriserede og registrerede revisorer (Revisornævnet)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 5, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "7", 0⟩, ⟨"§ 2, stk. 5", "20", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "9", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 5", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080080205

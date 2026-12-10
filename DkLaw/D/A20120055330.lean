import DkLaw.Basic

namespace DkLaw.D.A20120055330
open DkLaw

def law : Law :=
  ⟨"A20120055330", "/eli/lta/2012/553", "LOVH",
   "Lov om Institut for Menneskerettigheder – Danmarks Nationale Menneskerettighedsinstitution", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 9, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 4⟩, ⟨"§ 3, stk. 2", "3", 5⟩, ⟨"§ 3, stk. 2", "3", 6⟩, ⟨"§ 11, stk. 5", "3", 2⟩, ⟨"§ 11, stk. 6", "3", 2⟩, ⟨"§ 11, stk. 7", "3", 2⟩, ⟨"§ 11, stk. 7", "3", 1⟩, ⟨"§ 11, stk. 8", "3", 2⟩, ⟨"§ 11, stk. 9", "5", 1⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 13", "18", 0⟩, ⟨"§ 14", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13", "§ 18", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120055330

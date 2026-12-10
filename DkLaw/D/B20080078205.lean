import DkLaw.Basic

namespace DkLaw.D.B20080078205
open DkLaw

def law : Law :=
  ⟨"B20080078205", "/eli/lta/2008/782", "BEKH",
   "Bekendtgørelse for Grønland om anmeldelse, registrering, gebyr samt offentliggørelse m.v. i Erhvervs- og Selskabsstyrelsen (Anmeldelsesbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 5, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 5, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "25", 0⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "11", 3⟩, ⟨"§ 12, stk. 3", "11", 1⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 17, stk. 1", "9", 1⟩, ⟨"§ 23, stk. 1", "2", 2⟩, ⟨"§ 23, stk. 2", "25", 5⟩, ⟨"§ 28, stk. 5", "22", 2⟩, ⟨"§ 28, stk. 5", "19", 0⟩, ⟨"§ 28, stk. 5", "28", 1⟩, ⟨"§ 28, stk. 5", "28", 2⟩, ⟨"§ 28, stk. 5", "28", 3⟩, ⟨"§ 28, stk. 5", "28", 4⟩, ⟨"§ 30", "2", 0⟩, ⟨"§ 30", "4", 0⟩, ⟨"§ 30", "5", 0⟩, ⟨"§ 30", "24", 0⟩, ⟨"§ 30", "26", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080078205

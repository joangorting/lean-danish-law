import DkLaw.Basic

namespace DkLaw.D.B20130165805
open DkLaw

def law : Law :=
  ⟨"B20130165805", "/eli/lta/2013/1658", "BEKH",
   "Bekendtgørelse om adgang til kommunale og regionale sundhedsydelser, der ikke er sygehusbehandling, til personer fra andre EU/EØS-lande, Færøerne og Grønland", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 2", "227", 5⟩, ⟨"§ 2", "227", 6⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 227", "missing_para"⟩, ⟨"§ 2", "§ 227", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130165805

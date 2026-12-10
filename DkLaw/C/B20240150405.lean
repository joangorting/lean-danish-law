import DkLaw.Basic
import DkLaw.D.A20200135329
import DkLaw.D.A20250060429
import DkLaw.D.A20250064929

namespace DkLaw.C.B20240150405
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 1", "A20200135329", "9 f", 1⟩, ⟨"§ 3, stk. 1", "A20200135329", "9 f", 2⟩, ⟨"§ 4", "A20200135329", "9 f", 1⟩, ⟨"§ 5, stk. 1", "A20200135329", "9 f", 0⟩, ⟨"§ 5, stk. 2", "A20200135329", "9 f", 0⟩, ⟨"§ 7, stk. 1", "A20200135329", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20200135329", "9 f", 4⟩, ⟨"Indledning (hjemmel)", "A20200135329", "15", 3⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := [⟨"§ 1", "A20200135329 § 9 f", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20200135329 § 9 f", "missing_para"⟩, ⟨"§ 4", "A20200135329 § 9 f", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20200135329 § 9 f", "missing_para"⟩, ⟨"§ 5, stk. 2", "A20200135329 § 9 f", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20200135329 § 9 f", "missing_para"⟩]
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20250060429", "11 a", 2⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20250064929", "10 a", 2⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

end DkLaw.C.B20240150405

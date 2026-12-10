import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20240019929
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20250058805
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230027129", "4 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230027129", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230027129", "4 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230027129", "24 a", 2⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20240019929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240019929", "3 a", 1⟩, ⟨"§ 1, stk. 2", "A20240019929", "4", 1⟩, ⟨"§ 1, stk. 2", "A20240019929", "2 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240019929", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240019929", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240019929", "5", 3⟩]
def expectedExtFaults_A20240019929_0 : List ParaFault := []
theorem ext_verified_A20240019929_0 : checkExtParaRefsTo DkLaw.D.A20240019929.law extRefs_A20240019929_0 = expectedExtFaults_A20240019929_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240103129", "22", 8⟩, ⟨"§ 1, stk. 2", "A20240103129", "22 a", 1⟩, ⟨"§ 1, stk. 2", "A20240103129", "26", 1⟩, ⟨"§ 1, stk. 2", "A20240103129", "25", 0⟩, ⟨"§ 1, stk. 2", "A20240103129", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "22", 9⟩, ⟨"Indledning (hjemmel)", "A20240103129", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20240103129 § 26", "repealed_para"⟩]
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260054429", "22 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "22 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20250058805

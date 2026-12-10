import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20240096405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 23, stk. 4", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 3", "A20240103129", "5", 1⟩, ⟨"§ 7, stk. 1", "A20240103129", "6", 0⟩, ⟨"§ 7, stk. 1", "A20240103129", "12", 0⟩, ⟨"§ 7, stk. 1", "A20240103129", "54", 0⟩, ⟨"§ 19", "A20240103129", "6", 0⟩, ⟨"§ 19", "A20240103129", "12", 0⟩, ⟨"§ 25, stk. 1", "A20240103129", "66", 0⟩, ⟨"§ 25, stk. 2", "A20240103129", "66", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "35 f", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "55", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260054429", "85 a", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20240096405

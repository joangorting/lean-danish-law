import DkLaw.Basic
import DkLaw.D.A20230146129
import DkLaw.D.A20240019929
import DkLaw.D.A20240020029
import DkLaw.D.A20240061230

namespace DkLaw.C.B20240084605
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230146129", "10", 2⟩, ⟨"§ 1, stk. 2", "A20230146129", "10", 3⟩, ⟨"§ 1, stk. 2", "A20230146129", "17", 1⟩, ⟨"§ 1, stk. 2", "A20230146129", "23 d", 2⟩, ⟨"§ 1, stk. 2", "A20230146129", "23 d", 4⟩, ⟨"§ 1, stk. 2", "A20230146129", "23 k", 1⟩, ⟨"§ 1, stk. 2", "A20230146129", "28", 1⟩, ⟨"§ 1, stk. 2", "A20230146129", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20230146129", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230146129", "25", 2⟩, ⟨"Indledning (hjemmel)", "A20230146129", "28 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230146129", "38", 2⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

def extRefs_A20240019929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240019929", "1", 2⟩, ⟨"§ 1, stk. 2", "A20240019929", "2", 1⟩, ⟨"§ 1, stk. 2", "A20240019929", "2 a", 0⟩, ⟨"§ 1, stk. 2", "A20240019929", "3 a", 1⟩, ⟨"§ 1, stk. 2", "A20240019929", "4", 1⟩, ⟨"§ 2", "A20240019929", "4 c", 0⟩, ⟨"§ 2", "A20240019929", "4 e", 0⟩, ⟨"§ 2", "A20240019929", "4 f", 0⟩, ⟨"§ 2", "A20240019929", "5", 2⟩, ⟨"§ 2", "A20240019929", "6 a", 0⟩, ⟨"§ 2", "A20240019929", "6 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240019929", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240019929", "2 a", 4⟩, ⟨"Indledning (hjemmel)", "A20240019929", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240019929", "4 e", 0⟩, ⟨"Indledning (hjemmel)", "A20240019929", "5", 3⟩]
def expectedExtFaults_A20240019929_0 : List ParaFault := []
theorem ext_verified_A20240019929_0 : checkExtParaRefsTo DkLaw.D.A20240019929.law extRefs_A20240019929_0 = expectedExtFaults_A20240019929_0 := by decide +kernel

def extRefs_A20240020029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240020029", "3 d", 1⟩, ⟨"§ 1, stk. 2", "A20240020029", "3 d", 3⟩, ⟨"Indledning (hjemmel)", "A20240020029", "1 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240020029", "3 f", 0⟩, ⟨"Indledning (hjemmel)", "A20240020029", "5 c", 2⟩]
def expectedExtFaults_A20240020029_0 : List ParaFault := []
theorem ext_verified_A20240020029_0 : checkExtParaRefsTo DkLaw.D.A20240020029.law extRefs_A20240020029_0 = expectedExtFaults_A20240020029_0 := by decide +kernel

def extRefs_A20240061230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240061230", "19", 0⟩]
def expectedExtFaults_A20240061230_0 : List ParaFault := []
theorem ext_verified_A20240061230_0 : checkExtParaRefsTo DkLaw.D.A20240061230.law extRefs_A20240061230_0 = expectedExtFaults_A20240061230_0 := by decide +kernel

end DkLaw.C.B20240084605

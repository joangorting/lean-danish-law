import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20220022129
import DkLaw.D.A20250100129
import DkLaw.D.A20260011929

namespace DkLaw.C.B20250144105
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 2, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 3, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "20 a", 3⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250100129", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250100129", "26", 0⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011929", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "51", 1⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := []
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20250144105

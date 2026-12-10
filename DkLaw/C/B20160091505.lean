import DkLaw.Basic
import DkLaw.D.A20150187130
import DkLaw.D.A20260084229
import DkLaw.D.B20130126005

namespace DkLaw.C.B20160091505
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"§ 6", "A20150187130", "2", 0⟩, ⟨"§ 7, stk. 1", "A20150187130", "2", 0⟩, ⟨"§ 9", "A20150187130", "2", 0⟩, ⟨"§ 11, stk. 1", "A20150187130", "2", 0⟩, ⟨"§ 11, stk. 3", "A20150187130", "2", 0⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20130126005_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20130126005", "1", 1⟩, ⟨"§ 1, stk. 1", "B20130126005", "1", 2⟩, ⟨"§ 1, stk. 2", "B20130126005", "1", 1⟩, ⟨"§ 1, stk. 2", "B20130126005", "1", 2⟩]
def expectedExtFaults_B20130126005_0 : List ParaFault := []
theorem ext_verified_B20130126005_0 : checkExtParaRefsTo DkLaw.D.B20130126005.law extRefs_B20130126005_0 = expectedExtFaults_B20130126005_0 := by decide +kernel

end DkLaw.C.B20160091505

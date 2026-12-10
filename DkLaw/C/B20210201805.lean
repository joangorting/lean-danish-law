import DkLaw.Basic
import DkLaw.D.A20210115530
import DkLaw.D.A20260043229
import DkLaw.D.B20150082005

namespace DkLaw.C.B20210201805
open DkLaw

def extRefs_A20210115530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210115530", "182", 3⟩, ⟨"Indledning (hjemmel)", "A20210115530", "184", 6⟩, ⟨"Indledning (hjemmel)", "A20210115530", "186", 8⟩, ⟨"Indledning (hjemmel)", "A20210115530", "189", 0⟩, ⟨"Indledning (hjemmel)", "A20210115530", "192", 8⟩, ⟨"Indledning (hjemmel)", "A20210115530", "270", 1⟩]
def expectedExtFaults_A20210115530_0 : List ParaFault := []
theorem ext_verified_A20210115530_0 : checkExtParaRefsTo DkLaw.D.A20210115530.law extRefs_A20210115530_0 = expectedExtFaults_A20210115530_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "5", 1⟩, ⟨"§ 2", "A20260043229", "5", 1⟩, ⟨"§ 3, stk. 1", "A20260043229", "259", 0⟩, ⟨"§ 3, stk. 1", "A20260043229", "260", 0⟩, ⟨"§ 4, stk. 4", "A20260043229", "259", 0⟩, ⟨"§ 4, stk. 4", "A20260043229", "260", 0⟩, ⟨"§ 5, stk. 2", "A20260043229", "259", 0⟩, ⟨"§ 5, stk. 2", "A20260043229", "260", 0⟩, ⟨"§ 7, stk. 1", "A20260043229", "224 a", 0⟩, ⟨"§ 7, stk. 3", "A20260043229", "224 a", 0⟩, ⟨"§ 7, stk. 4", "A20260043229", "224 a", 0⟩, ⟨"§ 8, stk. 3", "A20260043229", "259", 0⟩, ⟨"§ 8, stk. 3", "A20260043229", "260", 0⟩, ⟨"§ 9, stk. 2", "A20260043229", "259", 0⟩, ⟨"§ 9, stk. 2", "A20260043229", "260", 0⟩, ⟨"§ 10, stk. 2", "A20260043229", "224 a", 0⟩, ⟨"§ 10, stk. 3", "A20260043229", "224 a", 0⟩, ⟨"§ 10, stk. 4", "A20260043229", "259", 0⟩, ⟨"§ 10, stk. 4", "A20260043229", "260", 0⟩, ⟨"§ 11, stk. 3", "A20260043229", "259", 0⟩, ⟨"§ 11, stk. 3", "A20260043229", "260", 0⟩, ⟨"§ 12", "A20260043229", "259", 0⟩, ⟨"§ 12", "A20260043229", "260", 0⟩, ⟨"§ 13, stk. 5", "A20260043229", "259", 0⟩, ⟨"§ 13, stk. 5", "A20260043229", "260", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "245 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "259", 10⟩, ⟨"Indledning (hjemmel)", "A20260043229", "260", 8⟩, ⟨"Indledning (hjemmel)", "A20260043229", "261 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "264", 8⟩, ⟨"Indledning (hjemmel)", "A20260043229", "265", 8⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20150082005_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20150082005", "2", 2⟩]
def expectedExtFaults_B20150082005_0 : List ParaFault := []
theorem ext_verified_B20150082005_0 : checkExtParaRefsTo DkLaw.D.B20150082005.law extRefs_B20150082005_0 = expectedExtFaults_B20150082005_0 := by decide +kernel

end DkLaw.C.B20210201805

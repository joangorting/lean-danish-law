import DkLaw.Basic
import DkLaw.D.A20230017929
import DkLaw.D.A20250037029
import DkLaw.D.A20250077430
import DkLaw.D.A20250116429
import DkLaw.D.A20250150029
import DkLaw.D.A20260011829
import DkLaw.D.B20230063505
import DkLaw.D.B20260100705

namespace DkLaw.C.B20250066305
open DkLaw

def extRefs_A20230017929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230017929", "2", 1⟩, ⟨"§ 3, stk. 1", "A20230017929", "2", 2⟩, ⟨"§ 3, stk. 2", "A20230017929", "3", 0⟩, ⟨"§ 3, stk. 2", "A20230017929", "4", 0⟩, ⟨"§ 38, stk. 2", "A20230017929", "7 a", 0⟩, ⟨"§ 38, stk. 2", "A20230017929", "7 e", 0⟩, ⟨"§ 38, stk. 2", "A20230017929", "7 f", 0⟩, ⟨"§ 38, stk. 2", "A20230017929", "7 h", 0⟩, ⟨"§ 68, stk. 4", "A20230017929", "7 a", 0⟩, ⟨"§ 68, stk. 4", "A20230017929", "7 e", 0⟩, ⟨"§ 68, stk. 4", "A20230017929", "7 f", 0⟩, ⟨"§ 68, stk. 4", "A20230017929", "7 h", 0⟩, ⟨"§ 73, stk. 2", "A20230017929", "7 g", 2⟩, ⟨"§ 93, stk. 4", "A20230017929", "8", 2⟩, ⟨"§ 93, stk. 5", "A20230017929", "8", 2⟩, ⟨"§ 102, stk. 1", "A20230017929", "17", 2⟩, ⟨"§ 102, stk. 3", "A20230017929", "17", 2⟩, ⟨"§ 102, stk. 4", "A20230017929", "17", 2⟩, ⟨"§ 102, stk. 5", "A20230017929", "17", 2⟩, ⟨"§ 102, stk. 6", "A20230017929", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20230017929", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20230017929", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20230017929", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230017929", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20230017929", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20230017929", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20230017929", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20230017929", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20230017929", "7", 7⟩, ⟨"Indledning (hjemmel)", "A20230017929", "7 e", 4⟩, ⟨"Indledning (hjemmel)", "A20230017929", "7 h", 0⟩, ⟨"Indledning (hjemmel)", "A20230017929", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20230017929", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20230017929", "15", 5⟩, ⟨"Indledning (hjemmel)", "A20230017929", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20230017929", "20", 2⟩]
def expectedExtFaults_A20230017929_0 : List ParaFault := []
theorem ext_verified_A20230017929_0 : checkExtParaRefsTo DkLaw.D.A20230017929.law extRefs_A20230017929_0 = expectedExtFaults_A20230017929_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20250037029", "2", 1⟩, ⟨"§ 49, stk. 3", "A20250037029", "2", 1⟩, ⟨"§ 49, stk. 4", "A20250037029", "5", 0⟩, ⟨"§ 76, stk. 1", "A20250037029", "2", 2⟩, ⟨"§ 86, stk. 2", "A20250037029", "14", 0⟩, ⟨"§ 86, stk. 2", "A20250037029", "15", 0⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 110, stk. 2", "A20250077430", "3", 2⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_A20250116429_0 : List ExtParaRef := [⟨"§ 65", "A20250116429", "9", 1⟩, ⟨"§ 82, stk. 1", "A20250116429", "2 a", 0⟩]
def expectedExtFaults_A20250116429_0 : List ParaFault := []
theorem ext_verified_A20250116429_0 : checkExtParaRefsTo DkLaw.D.A20250116429.law extRefs_A20250116429_0 = expectedExtFaults_A20250116429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 42, stk. 2", "A20250150029", "16", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260011829", "1", 0⟩, ⟨"§ 33, stk. 1", "A20260011829", "2", 0⟩, ⟨"§ 92, stk. 1", "A20260011829", "2", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_B20230063505_0 : List ExtParaRef := [⟨"§ 18", "B20230063505", "3", 0⟩]
def expectedExtFaults_B20230063505_0 : List ParaFault := []
theorem ext_verified_B20230063505_0 : checkExtParaRefsTo DkLaw.D.B20230063505.law extRefs_B20230063505_0 = expectedExtFaults_B20230063505_0 := by decide +kernel

def extRefs_B20260100705_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20260100705", "55", 1⟩, ⟨"§ 4, stk. 1", "B20260100705", "55", 2⟩, ⟨"§ 4, stk. 1", "B20260100705", "55", 3⟩, ⟨"§ 60, stk. 3", "B20260100705", "55", 1⟩, ⟨"§ 60, stk. 4", "B20260100705", "72", 2⟩]
def expectedExtFaults_B20260100705_0 : List ParaFault := []
theorem ext_verified_B20260100705_0 : checkExtParaRefsTo DkLaw.D.B20260100705.law extRefs_B20260100705_0 = expectedExtFaults_B20260100705_0 := by decide +kernel

end DkLaw.C.B20250066305
